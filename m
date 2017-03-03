From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Firewire on ARM
Message-ID: <635f261e-3b36-c18f-0cce-f0c58ae4b827@gmail.com>
Date: Fri, 3 Mar 2017 14:17:02 +0100
MIME-Version: 1.0
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

has anyone successfully got Linux firewire running on an ARM device 
(Cortex A9, A15 etc.)?

I currently try to get it running on a Texas Instruments Sitara board 
with miniPCIe slots. The firewire cards I'm using are an LSI FW643 and a 
Texas Instruments XIO2213. Both cards run without any problems on x86.

I can see both cards on pcie using lspci.

The OHCI driver loads successfully, but no nodes are discovered. Using a 
FireSpy device for sniffing on the firewire wire shows that the Sitara 
never makes any read requests to read out the ConfigROM of other nodes.

Any ideas?

Regards,

Stephan



