Message-Id: <200507291349.j6TDnJ7L030275@netlx050.vf.utwente.nl>
From: "Zhang Yuchen" <y.zhang-4@student.utwente.nl>
Subject: RE: 3rd quadlet of header implicitly  changed
MIME-Version: 1.0
In-Reply-To: <200507282104.j6SL4Ib28973@linuxupdserver.utsp.utwente.nl>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 29 06:50:28 2005
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

> I got a strange problem when trying to sent WRITE request 
> from one node to
> another: the 3rd quadlet of header is totally changed on the 
> receiving side.
> Because of this, my high-level application can not receive 
> the Write request at all. But READ request is transferred as 
> normal. What could be the cause of this strange problem? Is 
> there any CRC in OHCI that implicitly changes the 3rd quadlet 
> of header? 

The problem is more clear now: only when I do block asynchronous transmit
(i.e. can be write request or read response), the 3rd quadlet (destination
address offset low) will get changed (to a wierd number I totally can not
recognize).I guess it is somewhere register setting in OHCI, (I changed OHCI
driver a little bit to adapt it to realtime, but not that much, especially I
think I did not touch the register setting part)
Any hints or suggestion? I am totally clueless now. 

Thanks.
Yuchen

> 
> 
> -------------------------------------------------------
> SF.Net email is Sponsored by the Better Software Conference & 
> EXPO September 19-22, 2005 * San Francisco, CA * Development 
> Lifecycle Practices Agile & Plan-Driven Development * 
> Managing Projects & Teams * Testing & QA Security * Process 
> Improvement & Measurement * http://www.sqe.com/bsce5sf 
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




