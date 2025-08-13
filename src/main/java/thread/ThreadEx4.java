package thread;

import java.util.stream.IntStream;

public class ThreadEx4 {

	public static void main(String[] args) {
		Thread th = new Thread(() -> {
			IntStream.range(1, 5).forEach((i) ->{
				
					System.out.println("ELd");
					try {
						Thread.sleep(500);
					}catch (InterruptedException e) {
						e.printStackTrace();
					// 1초 지연 1000ms
				}
			});
		});
		th.start();
		for (int i=0; i<5; i++) {
			System.out.println("삐");
			try {
				Thread.sleep(500);
			}catch (InterruptedException e) {
				e.printStackTrace();
			}// 1초 지연 1000ms
		}
	}

}
