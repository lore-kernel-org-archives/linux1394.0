From: "Mark Knecht" <mknecht@controlnet.com>
Subject: RE: UPDATE: Per node tlabel's now implemented
Message-ID: <000401c276c7$e254c150$b50aa8c0@mknecht>
MIME-Version: 1.0
In-Reply-To: <20021018155638.GX540@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 18 10:05:05 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Ben Collins' <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben,
   Since all Async transactions are cancelled on a bus reset, under what
conditions could we _NOT_ do cleanup of these labels?

   I think we have to...

   I would suggest that we keep track of maybe the last label used before
the bus reset and make the first label following the reset start from one
higher. This would help identify, at least in simple cases, if something was
amiss and old labels were still being used.

Mark

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net]On Behalf Of Ben
Collins
Sent: Friday, October 18, 2002 8:57 AM
To: Manfred Weihs
Cc: Kristian Hogsberg; linux1394-devel@lists.sourceforge.net
Subject: Re: UPDATE: Per node tlabel's now implemented


>
> >[1] Which means I agree with your tpool[63] array approach.
>
> fine.
>
> >We could
> >also have node entry pointers here so we could do the node ID -> node
> >entry lookop in constant time, instead of looping through all node

How about this. a tpool[63], and when each node_entry is created, we do:

	ne->tpool = &tpool[nodeid];

That seems the best approach to me.


I'm wondering if we should do any tlabel cleanup on bus resets. Anyone?

--
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/


-------------------------------------------------------
This sf.net email is sponsored by:ThinkGeek
Welcome to geek heaven.
http://thinkgeek.com/sf
_______________________________________________
mailing list linux1394-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/linux1394-devel





