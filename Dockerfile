# Sử dụng Tomcat 9 với JDK 8 để tương thích với cấu hình Java EE javax.servlet
FROM tomcat:9.0-jdk8-openjdk-slim

# Xóa các ứng dụng mặc định của Tomcat để tránh xung đột
RUN rm -rf /usr/local/tomcat/webapps/*

# Sao chép file WAR của dự án vào thư mục triển khai của Tomcat
# Đổi tên thành ROOT.war để ứng dụng chạy tại trang chủ (http://localhost:8080/) thay vì http://localhost:8080/WebApplication1/
COPY dist/WebApplication1.war /usr/local/tomcat/webapps/ROOT.war

EXPOSE 8080
CMD ["catalina.sh", "run"]
