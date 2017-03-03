Subject: Re: Firewire on ARM
References: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
	<0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Message-ID: <3f797117-6ca6-5ec8-f4f9-b99efad089b5@gmail.com>
Date: Fri, 3 Mar 2017 17:42:41 +0100
MIME-Version: 1.0
In-Reply-To: <0cdfa3d4-8a24-c58e-ecf3-917624d897f4@ladisch.de>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net


 > Do any interrupts happen (see /proc/interrupts)?

Yes, but only 4.

 > If yes, this might be a problem with DMA.

That's what I assume. But reading the driver and the DMA documentation 
in the linux source tree did not showed me something obvious.

 > Do other PCIe cards work?

That's something I currently don't know. I just purchased a miniPCIe 
ethernet card to figure out in my board.

Regards,

Stephan




