import axios, { AxiosInstance, AxiosRequestConfig, AxiosResponse } from '@ohos/axios';

export interface QueryParam {
  key: string;
  value: string;
}

/**
 * 负责成员：成员 D（在线 API 与网络层）
 * 任务：完善 @ohos/axios 拦截器、日志打印、超时配置与错误处理
 */
export class HttpClient {
  private static instance: HttpClient | undefined = undefined;
  private readonly client: AxiosInstance;

  private constructor() {
    const config: AxiosRequestConfig = {
      timeout: 10000
    };
    this.client = axios.create(config);
    // TODO(成员D): 注册 request / response 拦截器与统一异常处理
  }

  static getInstance(): HttpClient {
    if (HttpClient.instance === undefined) {
      HttpClient.instance = new HttpClient();
    }
    return HttpClient.instance;
  }

  async get<T>(baseUrl: string, queryParams: QueryParam[] = []): Promise<T> {
    const url: string = HttpClient.buildUrl(baseUrl, queryParams);
    const reqConfig: AxiosRequestConfig = {
      method: 'GET',
      url: url
    };
    const response: AxiosResponse<T> = await this.client.request<T, AxiosResponse<T>>(reqConfig);
    return response.data;
  }

  private static buildUrl(baseUrl: string, queryParams: QueryParam[]): string {
    if (queryParams.length === 0) {
      return baseUrl;
    }
    const pairs: string[] = [];
    for (let i = 0; i < queryParams.length; i++) {
      pairs.push(`${encodeURIComponent(queryParams[i].key)}=${encodeURIComponent(queryParams[i].value)}`);
    }
    const sep: string = baseUrl.indexOf('?') === -1 ? '?' : '&';
    return `${baseUrl}${sep}${pairs.join('&')}`;
  }
}
