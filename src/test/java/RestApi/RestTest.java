package RestApi;

import com.intuit.karate.Runner;

public class RestTest {
    public static void main(String[] args){
        Runner.path("src/test/java/RestApi")
                .outputCucumberJson(true)
                .parallel(1);
    }
}


