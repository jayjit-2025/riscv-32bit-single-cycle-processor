library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity riscv_processor is
    Port (
        clk              : in STD_LOGIC;
        reset            : in STD_LOGIC;

        debug_pc         : out STD_LOGIC_VECTOR(31 downto 0);
        debug_instruction: out STD_LOGIC_VECTOR(31 downto 0);
        debug_alu_result : out STD_LOGIC_VECTOR(31 downto 0);
        debug_reg_write  : out STD_LOGIC;
        debug_mem_write  : out STD_LOGIC;
        debug_zero       : out STD_LOGIC
    );
end riscv_processor;

architecture Behavioral of riscv_processor is

    signal pc_current, pc_next : STD_LOGIC_VECTOR(31 downto 0);

    signal instruction : STD_LOGIC_VECTOR(31 downto 0);

    signal read_data1, read_data2 : STD_LOGIC_VECTOR(31 downto 0);

    signal write_back_data : STD_LOGIC_VECTOR(31 downto 0);

    signal alu_input2 : STD_LOGIC_VECTOR(31 downto 0);

    signal alu_result : STD_LOGIC_VECTOR(31 downto 0);

    signal memory_data : STD_LOGIC_VECTOR(31 downto 0);

    signal immediate : STD_LOGIC_VECTOR(31 downto 0);

    signal pc_plus4 : STD_LOGIC_VECTOR(31 downto 0);

    signal branch_target, jalr_target, auipc_result : STD_LOGIC_VECTOR(31 downto 0);

    signal reg_write, mem_read, mem_write : STD_LOGIC;

    signal mem_to_reg, alu_src, branch, jump, jalr, lui, auipc : STD_LOGIC;

    signal alu_sel : STD_LOGIC_VECTOR(3 downto 0);

    signal zero_flag, lt_flag, branch_taken : STD_LOGIC;

begin

    -- Program Counter

    PC_UNIT: entity work.program_counter
    port map (
        clk => clk,
        reset => reset,
        next_pc => pc_next,
        pc => pc_current
    );


    -- Instruction Memory

    IM_UNIT: entity work.instruction_memory
    port map (
        address => pc_current,
        instruction => instruction
    );


    -- Control Unit

    CU_UNIT: entity work.control_unit
    port map (
        opcode => instruction(6 downto 0),
        funct3 => instruction(14 downto 12),
        funct7 => instruction(31 downto 25),
        reg_write => reg_write,
        mem_read => mem_read,
        mem_write => mem_write,
        mem_to_reg => mem_to_reg,
        alu_src => alu_src,
        branch => branch,
        jump => jump,
        jalr => jalr,
        lui => lui,
        auipc => auipc,
        alu_sel => alu_sel
    );


    -- Register File

    RF_UNIT: entity work.register_file
    port map (
        clk => clk,
        reset => reset,
        read_reg1 => instruction(19 downto 15),
        read_reg2 => instruction(24 downto 20),
        write_reg => instruction(11 downto 7),
        write_data => write_back_data,
        reg_write => reg_write,
        read_data1 => read_data1,
        read_data2 => read_data2
    );


    -- Immediate Generator

    process(instruction)
    begin

        case instruction(6 downto 0) is

            when "0000011" | "0010011" | "1100111" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31 downto 20)), 32));

            when "1101111" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31) &
                                  instruction(19 downto 12) &
                                  instruction(20) &
                                  instruction(30 downto 21) & '0'), 32));

            when "0100011" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31 downto 25) &
                                  instruction(11 downto 7)), 32));

            when "1100011" =>
                immediate <= std_logic_vector(
                    resize(signed(instruction(31) &
                                  instruction(7) &
                                  instruction(30 downto 25) &
                                  instruction(11 downto 8) & '0'), 32));

            when "0110111" | "0010111" =>
                immediate <= instruction(31 downto 12) & x"000";

            when others =>
                immediate <= (others => '0');

        end case;

    end process;


    -- ALU Input Selection

    alu_input2 <= immediate when alu_src = '1'
                  else read_data2;


    -- ALU

    ALU_UNIT: entity work.alu
    port map (
        A => read_data1,
        B => alu_input2,
        ALU_Sel => alu_sel,
        Result => alu_result,
        Zero => zero_flag,
        LessThan => lt_flag
    );


    -- Data Memory

    DM_UNIT: entity work.data_memory
    port map (
        clk => clk,
        mem_read => mem_read,
        mem_write => mem_write,
        address => alu_result,
        write_data => read_data2,
        read_data => memory_data
    );


    -- Write Back Selection

    auipc_result <= std_logic_vector(unsigned(pc_current) + unsigned(immediate));

    write_back_data <= pc_plus4 when (jump = '1' or jalr = '1')
                       else immediate when lui = '1'
                       else auipc_result when auipc = '1'
                       else memory_data when mem_to_reg = '1'
                       else alu_result;


    -- Next Program Counter

    pc_plus4 <= std_logic_vector(unsigned(pc_current) + 4);

    branch_target <= std_logic_vector(
        signed(pc_current) + signed(immediate));

    jalr_target <= alu_result and x"FFFFFFFE";

    branch_taken <= '1' when branch = '1' and (
                        (instruction(14 downto 12) = "000" and zero_flag = '1') or -- BEQ
                        (instruction(14 downto 12) = "001" and zero_flag = '0') or -- BNE
                        (instruction(14 downto 12) = "100" and lt_flag = '1')      -- BLT
                    ) else '0';

    pc_next <= jalr_target when jalr = '1'
               else branch_target when (jump = '1' or branch_taken = '1')
               else pc_plus4;


    -- Debug Outputs

    debug_pc <= pc_current;

    debug_instruction <= instruction;

    debug_alu_result <= alu_result;

    debug_reg_write <= reg_write;

    debug_mem_write <= mem_write;

    debug_zero <= zero_flag;

end Behavioral;