Message-ID: <49B7D442.4040504@s5r6.in-berlin.de>
Date: Wed, 11 Mar 2009 16:09:54 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Help with reading configuration data
References: <afcacaf60903102144l42ba704ep100481d105c01c7a@mail.gmail.com>
In-Reply-To: <afcacaf60903102144l42ba704ep100481d105c01c7a@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Maheswaran Moothiringode <maheswaranmoothiringode@gmail.com>
Cc: 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

Maheswaran Moothiringode wrote:
> It would be great if someone could guide me through the whole process. I
> would like to study and do the code on my own. I would like to know what I
> should be studying.
> 
> I have already familiarized with the basics of firewire and its working and
> have got hold of the specification for the same. I am trying to get the IEEE
> 1212 specification also.

Configuration ROM is also somewhat explained in IEEE 1394 (-1995 too,
but -2008 is preferable).  But the data structures which are used to
form the config ROM are defined in IEEE 1212, hence my suggestion.

Dan Anderson's FireWire book is very convenient both for getting started
with FireWire and as a reference which is easier to work with than the
IEEE 1394 spec, although the book is not fully up-to-date with IEEE
1394a-2000 and anything that came later.

Device type specific contents of the configuration ROM are defined in
so-called Unit Architecture specifications, such as SBP-2, IIDC, and the
AV/C family of specs.

BTW, there is a utility called ieee1394diag whose GUI presents a
hierarchical view of the configuration ROM.  Maybe a look at the
ieee1394diag sources would be useful.
-- 
Stefan Richter
-=====-==--= --== -=-==
http://arcgraph.de/sr/



