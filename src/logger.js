import pinoHttp from "pino-http";

const logger = pinoHttp({
  formatters: {
    bindings(bindings) {
      return { hostname: bindings.hostname };
    },
  },
  transport: {
    target: "pino-pretty",
    options: {
      colorize: true,
      levelFirst: true,
      translateTime: "SYS:dd-mm-yyyy HH:MM:ss",
      messageFormat:
        "{req.method} {req.url} {res.statusCode} - {responseTime}ms",
      ignore: "req,res,responseTime",
    },
  },
});

export default logger;
