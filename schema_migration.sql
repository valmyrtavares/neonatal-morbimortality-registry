-- Migração para adicionar colunas faltantes na tabela 'pacientes' no Supabase
-- Executar este script no SQL Editor do Painel do Supabase

-- 1. Colunas adicionadas recentemente (incluindo exames_coracaozinho e exames complementares)
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_coracaozinho BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_coracaozinho_res TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_tipagem_sanguinea BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_tipagem_sanguinea_res TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_rov BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_rov_res TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_rx_ossos_longos BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_rx_ossos_longos_res TEXT;

-- 2. Medicamentos adicionais (Hidrocortisona, Insulina e outros)
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_hydrocortisona BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_hydrocortisona_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_hydrocortisona_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_insulina_regular BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_insulina_regular_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_insulina_regular_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_qual TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_dura TEXT;

-- 3. Linhas repetíveis de Antibióticos (Linhas 2, 3 e 4)
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_2_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_2_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_2_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_3_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_3_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_3_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_4_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_4_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_atb_outros_4_dura TEXT;

-- 4. Linhas repetíveis de Anticonvulsivantes (Linhas 2, 3 e 4)
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_2_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_2_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_2_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_3_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_3_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_3_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_4_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_4_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_conv_outros_4_dura TEXT;

-- 5. Linhas repetíveis de Sedativos (Linhas 2, 3 e 4)
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_2_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_2_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_2_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_3_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_3_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_3_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_4_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_4_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_sed_outros_4_dura TEXT;

-- 6. Linhas repetíveis de Outros Medicamentos (Linhas 2, 3 e 4)
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_2_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_2_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_2_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_3_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_3_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_3_dura TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_4_nome TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_4_inicio TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS med_outros_medicamentos_4_dura TEXT;

-- 7. Linhas repetíveis de Outros Exames (Linhas 2 a 6)
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_2 BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_2_qual TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_2_res TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_3 BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_3_qual TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_3_res TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_4 BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_4_qual TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_4_res TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_5 BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_5_qual TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_5_res TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_6 BOOLEAN DEFAULT FALSE;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_6_qual TEXT;
ALTER TABLE pacientes ADD COLUMN IF NOT EXISTS exames_outros_6_res TEXT;

-- 8. Correção de tipo de dados (nutricao_imunoterapia_colostro foi criado como BOOLEAN, mas é uma DATA)
ALTER TABLE pacientes ALTER COLUMN nutricao_imunoterapia_colostro DROP DEFAULT;
ALTER TABLE pacientes ALTER COLUMN nutricao_imunoterapia_colostro TYPE DATE USING NULL;

-- Forçar recarregamento do schema cache do PostgREST
NOTIFY pgrst, 'reload schema';
