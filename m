Message-ID: <4C652B7F.2020608@s5r6.in-berlin.de>
Date: Fri, 13 Aug 2010 13:24:47 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 16577] New: Firewire drive throughput slow, hangs,
	sbp2_scsi_aborts
References: <bug-16577-4803@https.bugzilla.kernel.org/>
	<4C652820.70001@s5r6.in-berlin.de>
In-Reply-To: <4C652820.70001@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

(Cc: linux1394-devel@lists.sourceforge.net)

> bugzilla-daemon@bugzilla.kernel.org wrote:
>> https://bugzilla.kernel.org/show_bug.cgi?id=16577
[...]
>> Hardware:
>>   Lenovo x201
>>   LaCie fw800 Expresscard/34
>>   LaCie fw800 Rugged Drive
[...]
>> Created an attachment (id=27425)
>>  --> (https://bugzilla.kernel.org/attachment.cgi?id=27425)
>> lspci -vnvn output

The part which is about the FireWire ExpressCard:
> 05:00.0 PCI bridge [0604]: Texas Instruments XIO2000(A)/XIO2200(A) PCI Express-to-PCI Bridge [104c:8231] (rev 03)
> 06:00.0 FireWire (IEEE 1394) [0c00]: Texas Instruments TSB82AA2 IEEE-1394b Link Layer Controller [104c:8025] (rev 01) (prog-if 10)

XIO2x00 and TSB82AA2 work quite well in practice, but many FireWire
cards with a TSB82AA2 link layer controller come with a TSB81BA3
physical layer at revision C or older.  These are seriously buggy when
used with 1394b alias FireWire 800 hardware.  They only work reasonably
with 1394a hardware or, more or less, with both 1394b and 1394a nodes
present at the same time.

However, I sure hope that a card as new as the LaCie ExpressCard
contains a TSB81BA3 of revision D or E which do not feature most of the
1394b related bugs of the earlier revisions.  Furthermore, your dmesg
(attachment 27424) does not show the typical failure mode of a bus with
early revisions of TSB81BA3, namely repeated bus resets.  I'll comment
on the dmesg next.

Likewise, the LaCie rugged drive may or may not contain one of those
older and seriously buggy TSB81BA3.  But again, the log does not show
the typical failure mode of these.
-- 
Stefan Richter
-=====-==-=- =--- -==-=
http://arcgraph.de/sr/



