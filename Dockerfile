FROM node:27.0.0-alpha.0.5.0-trixie

WORKDIR /avo

COPY package.json package-lock.json /prisma ./

RUN npm install

COPY . .

RUN npx prisma generate

EXPOSE 3000

CMD [ "npm","run","production" ]