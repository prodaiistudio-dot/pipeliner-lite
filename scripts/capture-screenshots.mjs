// Reproducible renderer screenshots using synthetic data only. Not a real project or an OS-level macOS screenshot.
import {chromium} from 'playwright';
import {createServer} from 'node:http';
import {readFile,mkdir} from 'node:fs/promises';
const root=new URL('../dist/',import.meta.url), output=new URL('../docs/screenshots/',import.meta.url);
await mkdir(output,{recursive:true});
const server=createServer(async(req,res)=>{const assets={'/':['index.html','text/html; charset=utf-8'],'/app.js':['app.js','application/javascript'],'/app.css':['app.css','text/css']};const item=assets[req.url];if(!item){res.writeHead(404);res.end();return;}try{res.setHeader('Content-Type',item[1]);res.end(await readFile(new URL(item[0],root)))}catch{res.writeHead(500);res.end()}});
await new Promise(resolve=>server.listen(0,'127.0.0.1',resolve));
const sample=(id,code,title,stage,topic,deadline,extra={})=>({id,code,title,stage,topic,deadline,research:'',ru:'',en:'',wpm:145,shots:[],assets:[],...extra});
const demo={version:1,selected:'demo-show',projects:[{id:'demo-show',name:'Демо • Творческая студия',type:'reels',style:{preset:'Cinematic',description:'Спокойный ритм, мягкий тёплый свет, естественные материалы.',palette:['#c49b71','#465269','#25252b'],composition:'Глубокая перспектива, чистый силуэт, мягкие тени.',typography:'Нейтральный гротеск, краткие титры.',avoid:'Избыточные эффекты и резкие переходы.'},episodes:[
 sample('demo-01','EP-01','История световой установки','Идея','Мини-документальный ролик о творческом процессе.','2027-01-15'),
 sample('demo-02','EP-02','От идеи к кадру','Сценарий','Короткий образовательный ролик о подготовке визуальной истории.','2027-01-20',{
 research:'Основная тема: как превратить идею в последовательность визуальных кадров.\n\n1. Определить главную мысль и целевую аудиторию.\n2. Разделить рассказ на короткие визуальные блоки.\n3. Подобрать цвет, свет и композицию для каждого кадра.\n\nДемонстрационные заметки: реальные источники и материалы не используются.',
 ru:'Каждая история начинается с идеи. Сначала мы выбираем настроение: мягкий свет, простые формы и спокойный ритм.\n\nЗатем разбиваем сценарий на короткие кадры. Один кадр объясняет одну мысль.\n\nКогда визуальный план готов, можно переходить к производству. Объединяем всё в одну понятную историю.',
 en:'Every story begins with an idea. First, choose a mood: soft light, simple shapes, and a calm rhythm.\n\nNext, divide the script into short shots. Each shot explains one idea.\n\nOnce the visual plan is ready, move into production. Bring everything together as one clear story.',
 shots:[{id:'shot01',tag:'3D',text:'Миниатюрная студия: мягкие тени, тёплый боковой свет',done:true,seconds:8,camera:'Общий план, медленный наезд',reference:'Cinematic · тёплая палитра'},{id:'shot02',tag:'AI',text:'Плавный пролёт над столом с раскадровкой',done:true},{id:'shot03',tag:'MG',text:'Анимированная схема из трёх последовательных этапов',done:false},{id:'shot04',tag:'ARCH',text:'Условный архивный кадр рабочего процесса',done:false},{id:'shot05',tag:'TEXT',text:'Титр: «От идеи к готовому кадру»',done:false}],
 assets:[{id:'asset01',name:'Пример цветовой палитры',reference:'Демонстрационный референс — тёплые оттенки'},{id:'asset02',name:'Композиция студии',reference:'Условное описание кадра; без личных файлов'},{id:'asset03',name:'Графика переходов',reference:'Пример: минималистичная геометрия'}]}),
 sample('demo-03','EP-03','Архитектура в деталях','Производство','Динамичная серия кадров с текстурами и геометрией.','2027-01-21',{shots:[{id:'s31',tag:'3D',text:'Модель здания',done:true},{id:'s32',tag:'AI',text:'Крупный план',done:false}]}),
 sample('demo-04','EP-04','Настроение города','Монтаж','Материал готов к финальной сборке.','2027-01-18',{shots:[{id:'s41',tag:'MG',text:'Монтажная карта',done:true},{id:'s42',tag:'TEXT',text:'Титры',done:true}]}),
 sample('demo-05','EP-05','Пять секунд композиции','Публикация','Демонстрационный короткий ролик готов.','2027-01-12')
]},{id:'demo-second',name:'Демо • Рекламный ролик',type:'ads',episodes:[]}]};
const browser=await chromium.launch({headless:true});try{
 const page=await browser.newPage({viewport:{width:1680,height:960},deviceScaleFactor:1});
 const errors=[];page.on('pageerror',err=>errors.push(err.message));
 await page.addInitScript(data=>{Object.defineProperty(window,'webkit',{configurable:true,value:{messageHandlers:{pipeliner:{postMessage(message){if(message.type==='load')queueMicrotask(()=>window.loadLiteState?.(structuredClone(data)));}}}}});},demo);
 await page.goto(`http://127.0.0.1:${server.address().port}/`);
 await page.locator('.board').getByText('От идеи к кадру',{exact:true}).waitFor();await page.screenshot({path:new URL('board.png',output).pathname,animations:'disabled'});
 await page.locator('.board').getByText('От идеи к кадру',{exact:true}).click();
 await page.getByRole('button',{name:'Сценарий',exact:true}).click();await page.getByRole('button',{name:'Параллельно',exact:true}).click();await page.getByRole('textbox',{name:'Сценарий RU'}).waitFor();await page.screenshot({path:new URL('scripts.png',output).pathname,animations:'disabled'});
 await page.getByRole('button',{name:'Раскадровка',exact:true}).click();await page.getByText('Инспектор кадра',{exact:true}).waitFor();await page.screenshot({path:new URL('storyboard.png',output).pathname,animations:'disabled'});
 await page.getByRole('button',{name:'Стиль',exact:true}).click();await page.getByRole('heading',{name:'Визуальный стиль',exact:true}).waitFor();await page.screenshot({path:new URL('style.png',output).pathname,animations:'disabled'});
 await page.getByRole('button',{name:'Монтаж',exact:true}).click();await page.getByText('Монтажная карта',{exact:true}).waitFor();await page.screenshot({path:new URL('montage.png',output).pathname,animations:'disabled'});
 if(errors.length)throw Error(errors.join('\n'));console.log('Captured five actual Lite renderer panels with synthetic example data.');
}finally{await browser.close();await new Promise(resolve=>server.close(resolve));}
