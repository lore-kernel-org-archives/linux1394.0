Message-ID: <49871165.8040403@s5r6.in-berlin.de>
Date: Mon, 02 Feb 2009 16:29:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: kernel BUG at drivers/ieee1394/dma.c:173!
References: <1233053211.5434.9.camel@monster.ev>	
	<497F32D5.1030304@s5r6.in-berlin.de>
	<1233227827.4923.32.camel@monster.ev>	
	<4981FB5B.4080003@s5r6.in-berlin.de>
	<1233585850.31491.2.camel@monster.ev>
In-Reply-To: <1233585850.31491.2.camel@monster.ev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: valery.bickov@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

Valery A. Bickov wrote:
> I've tried to use new FiWi stack with libdc1394 version 2.1.0, and it
> works fine :) Error with ROI was not occurred.

Great, thanks for trying the new drivers.

> But I'm surprising that all works with libraw1394 version 1.2.1 which I
> have installed.

libdc1394 v2 calls into libraw1394 only if the old kernel drivers are
active.  If the new kernel drivers are active, libdc1394 performs
everything through its own interface to firewire-core.
-- 
Stefan Richter
-=====-==--= --=- ---=-
http://arcgraph.de/sr/



