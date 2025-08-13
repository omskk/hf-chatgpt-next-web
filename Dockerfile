FROM node:18
RUN git clone https://github.com/Yidadaa/ChatGPT-Next-Web.git
WORKDIR "ChatGPT-Next-Web"
RUN npm i 
RUN npm run build
EXPOSE 3000
CMD ["npm", "run", "start"]
ENV CUSTOM_MODELS=-all,+Gemini-2.5-Pro,+Gemini-2.5-Flash,+Gemini-2.0-Flash,+Gemini-2.0-Pro
ENV DEFAULT_MODEL=Gemini-2.0-Flash
# 如果你不想让用户自行填入 API Key，将此环境变量设置为 1 即可。
ENV HIDE_USER_API_KEY=1 
