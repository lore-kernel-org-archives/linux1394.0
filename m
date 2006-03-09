Message-ID: <4411FF7B.5060009@papillon.ru>
From: Rumjantsev Egor <rumjantsev@papillon.ru>
MIME-Version: 1.0
Subject: firewire driver development
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar  9 20:26:05 2006
Content-Type: text/plain; charset=KOI8-R; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello.
Please help me with one trouble. I developed driver for my firewire 
device. All works fine but there is one trouble:
When i started transfer of data from my device and after that crond 
started its daily jobs my system crashed. It wasn't depend on time of 
work my driver. I mean it could work all day or night but when crond 
started my system crashed. I understand that in the moment of start 
crond the load of my system increase and may be for example there is 
some interrupts handling problems or maybe something else. Has anybody 
met with such problems ?
What i have to do to find out how to solve this trouble ?
Kernel 2.4.29, Mandrake 8.2

-- 
Egor Rumjantsev




