	FROM eclipse-temurin:8-jdk
	ADD jarstaging/com/valaxy/demo-workshop/2.1.3/demo-workshop-2.1.3.jar ttrend.jar
	ENTRYPOINT ["java", "-jar", "ttrend.jar"]