Message-ID: <449AB125.8000007@Ronneberger.net>
Date: Thu, 22 Jun 2006 17:03:01 +0200
From: Olaf Ronneberger <Olaf@Ronneberger.net>
MIME-Version: 1.0
Subject: How to detect dropped packets in viedo1394 DMA transfer?
Content-Type: text/plain; charset=ISO-8859-15; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Is there any way to detect dropped packets, when recieving using the 
video1394 DMA transfer?
I already tried to find any hints for that, but I did not find any code 
for checking the crc in the kernel module. Is this done in hardware by 
the firewire card, or is it just not implemented?
Best regards,

Olaf




