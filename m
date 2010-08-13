Message-ID: <4C656BC2.9020708@s5r6.in-berlin.de>
Date: Fri, 13 Aug 2010 17:58:58 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Split_Timeout, "unsolicited response", and RAID enclosures
References: <4C655702.1090005@s5r6.in-berlin.de> <4C65658B.3010506@ladisch.de>
In-Reply-To: <4C65658B.3010506@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> [...]  I suspect it cannot hurt to treat RCODE_CANCELLED just like
>> RCODE_COMPLETE in case of ORB_Pointer writes
> 
> To check whether the cancelled write actually succeeded, couldn't
> firewire-sbp2 just read ORB_Pointer?  I.e., is the ORB address
> guaranteed to be different from the last one?

It probably is different, but does not have to.  Besides, a) this is
atomic context we are speaking about here which makes state tracking a
little bit less easy, b) a read request right after a canceled write
transaction will certainly also be canceled, likely for the same reason
for which the previous transaction was canceled --- whatever reason that
was.
-- 
Stefan Richter
-=====-==-=- =--- -==-=
http://arcgraph.de/sr/



