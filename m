Message-ID: <4182AE55.3040503@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 kernel 2.6.9 trouble
References: <1098984695.3914.11.camel@localhost>	 <200410291448.49676.Andreas.Klauer@metamorpher.de> <1099060452.3914.26.camel@localhost>
In-Reply-To: <1099060452.3914.26.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 29 13:57:12 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Nils Faerber <nils.faerber@kernelconcepts.de>
Cc: linux1394-devel@lists.sourceforge.net

Nils Faerber wrote:
> it holds a lot of important data.

Then you should probably boot into kernel 2.4, at least for
write access. :-/

> I will also do a diff on the two trees ... maybe I can spot some magical
> change which can be reverted by a small patch.

The multi-unit problem was caused by a huge merge of the
config-rom branch into trunk IIRC.

> I am not susbcribed to the list and browsing/searching using the SF.net
> webinterface is quite annoying (slow...)

Alternative (but not substantially more comfortable) archives
are here:
http://marc.theaimsgroup.com/?l=linux1394-devel
http://marc.theaimsgroup.com/?l=linux1394-user
-- 
Stefan Richter
-=====-=-=-- =-=- ===-=
http://arcgraph.de/sr/



