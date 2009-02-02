Date: Mon, 02 Feb 2009 14:46:25 -0800
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Re: OHCI host chip for ARM non-PCI embedded systems
Message-ID: <3C3F98A451730CECC937A26F@[10.170.7.6]>
In-Reply-To: <86A9863E893E7F6BC10CA6EE@[10.170.7.6]>
References: <86A9863E893E7F6BC10CA6EE@[10.170.7.6]>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

After doing a bit more research, it looks like the 2.6 stack only has 
drivers for PCI-based chips. So I'm left with deciding between porting a 
2.4 driver for the GP2Lynx to 2.6, or figuring out how to glue a PCI bus to 
an ARM system. Or perhaps going to a completely different SBC that has PCI 
support.

I did find this patch to add non-PCI support to 2.6.9-uc0 (uClinux):

<http://article.gmane.org/gmane.linux.kernel.firewire.devel/4518>

Next I'll grab the latest uClinux patch set to see if it's still in there.



