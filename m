Message-ID: <47BFDBEC.9060104@ampex.com>
Date: Sat, 23 Feb 2008 00:40:12 -0800
From: Li Juen Hwang <lwen@ampex.com>
MIME-Version: 1.0
Subject: Re: [PATCH] ieee1394: nodemgr: fix leak of struct csr1212_keyval
References: <tkrat.37945da3d080e083@s5r6.in-berlin.de>
In-Reply-To: <tkrat.37945da3d080e083@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net



Hi,

does anyone have experience of using firewire 400 repeater made
by Grefen? Here is our problem.

Our customer added a Firewire 400 repeater (made by Gefen) between the 
responder
(our product, behaved like a disk) and the requester (a dual-core 
laptop) to increase
the cable length. Then on responder side, we started to see 'receive 
buffer(GRF)
empty' errors. (i.e. the responder got receive interrupt from 1394 link 
chip (TSB12V32
made by TI) but no packet is available in the receive buffer)
When there are a bunch of 'GRF empty's on responder side, the requester 
side start to
see data lost via DMA.

There are 3 opening connectors on this repeater, 2 were used by 
requester and responder.
When we connected the 3rd one to a bus analyzer to diagnose the problem, 
we saw
just a few 'GRF empty' (1 to 4) and the request side did not lose any data.

Here are my questions:
1. What is a normal way to increase cable lenght?
2. Is repeater ususally used to increase the cable length? If not, what 
is the condition to
use repeater?
3. Based on the information provided, is it possible for some one to 
figure out why the
'GRF empty' were greatly reduced when bus analyzer was connected to the 
repeater?


Thank you very much for your help.


Li-Juen Huang



