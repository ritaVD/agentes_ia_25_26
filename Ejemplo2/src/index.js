
//IMPORTACIONES (siempre al comienzo del archivo)
import dotenv from "dotenv";

// AÑADO las variables .env a este fichero

dotenv.config();
//todas las variables están en process.env.NOMBRE_VARIABLE

//mostrar por consola el valor de las variables de entorno

console.log("URL de acceso:  ", process.env.URL);
console.log("Puerto: ", process.env.PORT);
console.log(`Url con puerto: ${process.env.URL}:${Number(process.env.PORT)+1}`);