package vn.iotstar;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpServletResponseWrapper;
import org.springframework.beans.BeansException;
import org.springframework.beans.factory.config.BeanPostProcessor;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.boot.web.servlet.FilterRegistrationBean;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.Ordered;
import org.springframework.web.servlet.view.InternalResourceViewResolver;
import vn.iotstar.config.CustomSiteMeshFilter;

import java.io.IOException;
import java.util.Locale;

@SpringBootApplication
@Configuration
public class Bt5WebApplication {

    public static void main(String[] args) {
        SpringApplication.run(Bt5WebApplication.class, args);
    }

    @Bean
    public BeanPostProcessor jspViewResolverUtf8PostProcessor() {
        return new BeanPostProcessor() {
            @Override
            public Object postProcessAfterInitialization(Object bean, String beanName) throws BeansException {
                if (bean instanceof InternalResourceViewResolver resolver) {
                    resolver.setContentType("text/html; charset=UTF-8");
                }
                return bean;
            }
        };
    }

    @Bean
    public FilterRegistrationBean<Filter> forceUtf8Filter() {
        Filter filter = new Filter() {
            @Override
            public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
                    throws IOException, ServletException {
                request.setCharacterEncoding("UTF-8");
                response.setCharacterEncoding("UTF-8");
                if (response instanceof HttpServletResponse httpResp) {
                    HttpServletResponseWrapper wrapped = new HttpServletResponseWrapper(httpResp) {
                        @Override
                        public void setCharacterEncoding(String charset) {
                            super.setCharacterEncoding("UTF-8");
                        }

                        @Override
                        public void setContentType(String type) {
                            if (type != null && type.toLowerCase().startsWith("text/html")) {
                                super.setContentType("text/html; charset=UTF-8");
                            } else {
                                super.setContentType(type);
                            }
                        }

                        @Override
                        public void setLocale(Locale loc) {
                            super.setLocale(loc);
                            super.setCharacterEncoding("UTF-8");
                        }
                    };
                    chain.doFilter(request, wrapped);
                } else {
                    chain.doFilter(request, response);
                }
            }
        };
        FilterRegistrationBean<Filter> registration = new FilterRegistrationBean<>(filter);
        registration.addUrlPatterns("/*");
        registration.setOrder(Ordered.HIGHEST_PRECEDENCE);
        return registration;
    }

    @Bean
    public FilterRegistrationBean<CustomSiteMeshFilter> siteMeshFilter() {
        FilterRegistrationBean<CustomSiteMeshFilter> filterRegistrationBean = new FilterRegistrationBean<>();
        filterRegistrationBean.setFilter(new CustomSiteMeshFilter());
        filterRegistrationBean.addUrlPatterns("/*");
        filterRegistrationBean.setOrder(Ordered.HIGHEST_PRECEDENCE + 10);
        return filterRegistrationBean;
    }
}
