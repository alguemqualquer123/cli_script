#!/usr/bin/env node

const { program } = require('commander');
const chalk = require('chalk');
const path = require('path');
const fs = require('fs-extra');
const mustache = require('mustache');

program
  .name('fivem-cli')
  .description('CLI para criar boilerplates de scripts para FiveM')
  .version('1.0.0');

program
  .command('create')
  .description('Criar um novo script FiveM')
  .option('-t, --type <type>', 'Tipo de script (basic, custom, vrp, nui-react)', 'basic')
  .option('-n, --name <name>', 'Nome do resource')
  .option('-d, --display <display>', 'Nome para exibição')
  .option('-a, --author <author>', 'Nome do autor', 'FiveM Developer')
  .option('--desc <description>', 'Descrição do script')
  .option('--no-folder', 'Não criar em nova pasta')
  .action(async (options) => {
    console.log(chalk.cyan.bold('🚗 FiveM Boilerplate CLI'));
    console.log(chalk.gray('Crie scripts para FiveM rapidamente\n'));

    try {
      if (!options.name) {
        console.log(chalk.red('❌ Nome do resource é obrigatório'));
        console.log(chalk.gray('Use: fivem-cli create -n meu_script'));
        console.log(chalk.gray('Ou: fivem-cli create --name meu_script --type basic'));
        return;
      }

      const answers = {
        scriptType: options.type,
        resourceName: options.name,
        displayName: options.display || options.name.replace(/_/g, ' ').replace(/\b\w/g, l => l.toUpperCase()),
        author: options.author,
        description: options.desc || `Script ${options.display || options.name} para FiveM`,
        createFolder: options.folder
      };

      await createScript(answers);
      console.log(chalk.green.bold('\n✅ Script criado com sucesso!'));
      console.log(chalk.gray(`📁 Local: ${answers.createFolder ? answers.resourceName : './'}`));
      console.log(chalk.gray(`📋 Tipo: ${answers.scriptType}`));
    } catch (error) {
      console.error(chalk.red.bold('\n❌ Erro ao criar script:'), error.message);
    }
  });

program
  .command('list')
  .description('Listar templates disponíveis')
  .action(() => {
    console.log(chalk.cyan.bold('📋 Templates Disponíveis:'));
    console.log(chalk.gray('• basic      - Resource Básico'));
    console.log(chalk.gray('• custom     - Sistema Customizado'));
    console.log(chalk.gray('• vrp        - Framework vRP'));
    console.log(chalk.gray('• basic-nui-react     - Sistema Com UI Customizado'));
    console.log(chalk.gray('\nExemplo: fivem-cli create -n meu_script -t basic'));
  });

async function createScript(answers) {
  const templateDir = path.join(__dirname, '..', 'templates', answers.scriptType);
  const targetDir = answers.createFolder 
    ? path.join(process.cwd(), answers.resourceName)
    : process.cwd();

  if (answers.createFolder) {
    await fs.ensureDir(targetDir);
  }

  async function copyRecursive(srcDir, destDir) {
    const items = await fs.readdir(srcDir);
    
    for (const item of items) {
      const srcPath = path.join(srcDir, item);
      const destPath = path.join(destDir, item);
      const stat = await fs.stat(srcPath);
      
      if (stat.isDirectory()) {
        await fs.ensureDir(destPath);
        await copyRecursive(srcPath, destPath);
      } else {
        const templateContent = await fs.readFile(srcPath, 'utf8');
        
        const renderedContent = mustache.render(templateContent, {
          resourceName: answers.resourceName,
          displayName: answers.displayName,
          author: answers.author,
          description: answers.description,
          className: answers.resourceName.split('_').map(word => 
            word.charAt(0).toUpperCase() + word.slice(1)
          ).join('')
        });

        const targetFile = item.replace('resource_name', answers.resourceName);
        const targetPath = path.join(destDir, targetFile);
        
        await fs.writeFile(targetPath, renderedContent);
      }
    }
  }

  await copyRecursive(templateDir, targetDir);
}

program.parse();