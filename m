From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
Message-ID: <20040302084238.GA15222@localhost>
Reply-To: linux1394 devel <linux1394-devel@lists.sourceforge.net>
References: <20040301225323.12070.qmail@web60301.mail.yahoo.com> <4043C797.3020909@bitplanet.net>
Mime-Version: 1.0
In-Reply-To: <4043C797.3020909@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  2 00:56:07 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Kristian H?gsberg (krh@bitplanet.net):

> If you need to sniff the communication between the PC and the 410, and 
> don't have access to a professional sniffer, I can recommend
> 
> 	http://bitplanet.net/nosy

I found that nosy has problems with isochronous transmissions. It often completely locks 
the kernel if isoch transactions are in progress. 

I did not have the time to take a deeper look into it ( I will do in the future ) but maybe 
anybody already has an idea what the problem is. 


 -Arne


> 



