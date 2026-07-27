const fs = require('fs');
const slugs = {
  43: 'pulpito-salomao-madeira-macica',
  54: 'conjunto-3-cadeiras-luis-xv-altar-igreja',
  38: 'genuflexorio-madeira-macica',
  36: 'genuflexorio-duplo-madeira-macica',
  34: 'conjunto-5-cadeiras-luis-xv-altar-igreja',
  41: 'bancos-de-madeira-macica-ester-para-igreja',
  35: 'cadeira-luis-xv-madeira-macica-estofado',
  32: 'conjunto-3-cadeiras-benjamim-altar-igreja',
  61: 'conjunto-5-cadeiras-grecia-altar-igreja',
  39: 'bancos-de-madeira-macica-benjamim-para-igreja',
  31: 'conjunto-3-cadeiras-efraim-para-altar-de-igreja-madeira-macica-envernizada-com-tecido-suede',
  85: 'conjunto-5-cadeiras-benjamim-para-altar-de-igreja-madeira-macica-envernizada-com-tecido-suede',
  76: 'conjunto-5-cadeiras-efraim-para-altar-de-igreja-madeira-macica-envernizada-com-tecido-suede',
  56: 'mesa-de-centro-em-madeira-macica'
};

let content = fs.readFileSync('src/data.js', 'utf8');

for (const [id, slug] of Object.entries(slugs)) {
  const regex = new RegExp(`(\\"id\\"\\s*:\\s*${id}\\s*,)`);
  content = content.replace(regex, `$1\n    "slug": "${slug}",`);
}

fs.writeFileSync('src/data.js', content, 'utf8');
console.log('Done!');
