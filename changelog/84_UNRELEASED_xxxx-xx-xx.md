> ⚠️ xxxBREAKING CHANGESxxx

> ❗ xxxImportant upgrade informationXXX

> 💡 xxxMinor upgrade informationXXX

### New Feature: xxxx

- xxx

### Stock

- Added a new "Presets for new products" stock setting for the "Due date type" option of new products
- Optimized that "Presets for new products" (stock settings / top right corner settings menu) are now also applied for products created by external barcode lookup plugins
- Fixed that the status filter "_n_ products are overdue" on the stock overview page also counted/included expired products
- Fixed that copying a product with a "Quantity unit stock" not equal to its "Default quantity unit purchase" failed
- Fixed that on the transfer page the "Use a specific stock item" dropdown was not filtered correctly after selecting a product which has stock at more than one location
- Fixed that pie chart items on the stock report "Spendings" were not colored when having more than 22 entries
- Fixed that copying a product did not copy its Userfield values (if any)

### Shopping list

- It's now possible to copy a shopping list (button/dropdown menu "List actions" on the shopping list page)

### Recipes

- The recipe gallery view now also has a button per recipe to quickly add it to the meal plan
- Optimized that when an ingredient has a "Variable amount" set, it's now consistently displayed without an additional unit everywhere
- Fixed that copying a recipe did not copy its Userfield values (if any)

### Meal plan

- Fixed that sorting the column "Sort number" on the meal plan sections edit page sorted alphabetically instead of numerically

### Chores

- Fixed that skipping a chore consumed its "Consume product on chore execution" (if any)
- Fixed that tracking a chore which has a "Consume product on chore execution" with currently not enough stock was possible (although it looked like it failed silently on the web frontend)

### Calendar

- xxx

### Tasks

- xxx

### Batteries

- xxx

### Equipment

- xxx

### Userfields

- Fixed that sorting the column "Sort number" on the Userfields edit page sorted alphabetically instead of numerically

### General

- Optimized page load times of all pages where the product picker is displayed
- Optimized database performance affecting any transactions related to recipes and the meal plan

### API

- Endpoint `/stock/volatile`: Fixed that `overdue_products` also included expired products (so those already listed in `expired_products`)
- Endpoint `/objects/{entity}`: Improved performance when the objects have a lot of Userfields
- New API endpoint `/stock/shoppinglist/copy` (to copy a shopping list)
- The API endpoints `/stock/products/{productId}/open` and `/stock/products/by-barcode/{barcode}/open` now support a new (optional) `location_id` request body parameter (to only open stock entries at that location)
