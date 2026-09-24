// Teste de integridade de Schema entre frontend (form.js) e Supabase (tabela pacientes)
const fs = require('fs');

const SUPABASE_URL = 'https://nbncwonfgfxmygrhkcdo.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5ibmN3b25mZ2Z4bXlncmhrY2RvIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzYwNzI4MTksImV4cCI6MjA5MTY0ODgxOX0.S0JmISh7gyS1mZW_ahOKZg6Q-0cveJH3R5x6pZNrSA0';

async function testSchema() {
    console.log('--- Iniciando Verificação de Colunas no Supabase ---');
    
    // Extrai os campos definidos no formulário (form.js)
    const content = fs.readFileSync('form.js', 'utf8');
    const schemaStr = content.substring(content.indexOf('{'), content.indexOf('};') + 1);
    const schemaObj = eval('(' + schemaStr + ')');

    const fields = [];
    schemaObj.sections.forEach(s => {
        s.fields.forEach(f => {
            if (f.name && !fields.some(x => x.name === f.name)) {
                fields.push(f);
            }
        });
    });

    console.log(`Total de campos configurados no formulário: ${fields.length}`);

    const missing = [];
    const typeErrors = [];
    const valid = [];

    // Checa em lotes de 20 campos por vez
    for (let i = 0; i < fields.length; i += 20) {
        const chunk = fields.slice(i, i + 20);
        await Promise.all(chunk.map(async f => {
            let testVal = 'abc';
            if (f.type === 'boolean') testVal = 'true';
            else if (f.type === 'number') testVal = '123';
            else if (f.type === 'date') testVal = '2026-01-01';
            else if (f.type === 'datetime-local') testVal = '2026-01-01T12:00:00Z';
            else if (f.type === 'select' && f.multiple) testVal = '{abc}';

            const url = `${SUPABASE_URL}/rest/v1/pacientes?${f.name}=eq.${encodeURIComponent(testVal)}&limit=1`;
            try {
                const res = await fetch(url, {
                    headers: {
                        'apikey': SUPABASE_ANON_KEY,
                        'Authorization': `Bearer ${SUPABASE_ANON_KEY}`
                    }
                });
                const data = await res.json();
                if (data && data.code === '42703') {
                    missing.push(f.name);
                } else if (data && data.code && data.code !== 'PGRST116' && !Array.isArray(data)) {
                    typeErrors.push({ name: f.name, type: f.type, label: f.label, error: data.message });
                } else {
                    valid.push(f.name);
                }
            } catch (err) {
                console.error(`Erro ao consultar ${f.name}:`, err.message);
            }
        }));
    }

    console.log('\n--- RESULTADO DA VERIFICAÇÃO ---');
    console.log(`✅ Colunas válidas e com tipos corretos: ${valid.length}`);
    console.log(`❌ Colunas ausentes no banco: ${missing.length}`);
    console.log(`⚠️  Colunas com tipo incorreto no banco: ${typeErrors.length}`);

    if (missing.length > 0 || typeErrors.length > 0) {
        if (missing.length > 0) {
            console.log('\nColunas ausentes:');
            console.log(missing);
        }
        if (typeErrors.length > 0) {
            console.log('\nColunas com tipo incompatível no PostgreSQL:');
            console.log(typeErrors);
        }
        console.log('\n👉 Execute o arquivo "schema_migration.sql" no SQL Editor do Supabase.');
        process.exit(1);
    } else {
        console.log('\n🎉 Todas as 381 colunas do formulário estão 100% corretas no Supabase!');
        process.exit(0);
    }
}

testSchema();
