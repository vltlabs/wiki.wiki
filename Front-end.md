# Front-end

>"To do good front-end you need to make sure the app looks good and the code looks good."

### Preprocessors

Always use Jade / Slim instead of HTML. Slim for Rails projects, Jade for everything else.  
Always use SCSS instead of CSS. 

### Code Organization

>"Replace "can you build this?" with "can you maintain this without losing your minds?"

#### SCSS
Use Object Oriented CSS (OOCSS) approach to organize your stylesheets. Modularize your code so that you can reuse classes throughout your app. 

OOCSS works based on two principles: 
 
1. Separation of structure from skin  
2. Separation of containers from content  

For a full on explanation of the OOCSS concept, read this: [https://www.smashingmagazine.com/2011/12/an-introduction-to-object-oriented-css-oocss/](https://www.smashingmagazine.com/2011/12/an-introduction-to-object-oriented-css-oocss/)

Example folder structure:  
- `styles.scss` → Calls all the scss files and compiles to CSS  
- `/base` → color variables, typography, mixins  
- `/elements` → elements at its basic form. Eg: buttons, input, layout  
- `/components` → components contain a few elements. Eg: product-card, checkout-form, navbar  

#### Jade/Slim
Similar to the CSS, separate the code based on the components so that it can be reused easily. 

Example folder structure:  
- `index.jade` / `layout.jade` → base file  
- `/views` → files for each page  
- `/shared` → commonly shared components. Eg: navbar, footer  
- `/components` → components in the app. Best to keep this the same as classes in the SCSS /components folder. Eg: product-card, filter  
- `/modals` → modal views. Eg: modal-confirm  

### Code Style

Use BEM syntax to name classes. BEM works by naming classes using this convention: `Block__Element--Modifier`. This helps all devs who get on the project know where to find each class in the stylesheets, and where elements belong.

For more on BEM, read here: [http://getbem.com/naming/](http://getbem.com/naming/)

Examples of block__element--modifier:
```
.card__button--sold-out
.input.input--large
```

In your SCSS you can write your code this way to save time:
```
.card{
  &__button{ // equivalent to .card__button
    &--sold-out{ // equivalent to .card_button--sold-out

    }
  }
}
```

**Best practice: For every class you create, make a separate .scss file for it.**

### Design Accuracy

General aim is to get the app’s front-end UI to look at least 90% of what was designed.  
Use Zeplin or ask for the Sketch file to get accurate specifications of the design. 

>There is no point of great design or great tech, if the design doesn't get reflected in the final product.

### Things to check for before the site goes live
- Responsive views. Make sure it looks good on mobile.  
- Meta tags for SEO and social sharing  
- Favicons.  
- Make sure image sizes are small. Think of the load time.  


