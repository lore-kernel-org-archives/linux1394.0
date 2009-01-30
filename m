Date: Thu, 29 Jan 2009 18:33:57 -0800
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: OHCI host chip for ARM non-PCI embedded systems
Message-ID: <86A9863E893E7F6BC10CA6EE@[10.170.7.6]>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm considering building a uClinux-based embedded system using one of these 
boards:

<http://embeddedartists.com/products/uclinux/>

Most are based on NXP's LPC2xxx chips, which are ARM SoC's.

I want to create a custom daughtercard to supply isolated Firewire.

I looked at the list of supported host adapters at 
<http://www.linux1394.org/hcl.php?class_id=2> but the list seems to be 
targeted at board-level products. Can anyone recommend a chipset suitable 
for non-PCI use?



