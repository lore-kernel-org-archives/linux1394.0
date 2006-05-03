From: Daniel Wagner <wagi@monom.org>
Subject: Re: [Freebob-devel] sample rate
References: <443C3C3F.9060402@monom.org> <4458AF6E.6010000@monom.org> <4458C31C.1030105@joow.be>
In-Reply-To: <4458C31C.1030105@joow.be>
MIME-Version: 1.0
Message-Id: <200605032309.06971.wagi@monom.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May  3 14:10:02 2006
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, freebob-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> I see it otherwise:
> The spec discriminates between two types of transactions: "immediate"
> and "deferred" (8.1.1 & 8.1.2).

Ok, I have not read through the complete the standard to find out the real 
nature of the AV/C transactions.

> > On the other hand this is a legal behavior according the spec though not
> > very clever in my opinion. How do you know when the last response has
> > arrived? libavc1394 is not designed to handle this situation. As long no
> > manufacture uses this feature there is no problem.
>
> I think this is not legal, due to 7.3.4. This part says: "Taken
> together, the subunit_type and subunit_ID fields...
> ...The values in these fields remain unchanged in the response frame."

A bug has been filed. The next version of BeBoBs will behave correctly .)

cheers,
daniel



