Message-ID: <4043A2A5.8030500@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org> <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org> <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org>
In-Reply-To: <20040301202646.GG1078@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 13:06:00 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> On Mon, Mar 01, 2004 at 09:29:57PM +0100, Kristian H?gsberg wrote:
> 
>>Ben Collins wrote:
>>
>>>On Mon, Mar 01, 2004 at 08:32:19PM +0100, Kristian H?gsberg wrote:
>>>
>>>
>>>>Ben Collins wrote:
>>>>
>>>>
>>>>>Anyone using these drivers willing to make the changes to support the
>>>>>rawiso code (iso.c) as opposed to directly accessing OHCI? This would
>>>>>decouple these drivers from OHCI1394 and would make them more portable
>>>>>for new adapters (or adapters on embedded systems).
>>>>
>>>>As for amdtp, I would rather just remove it (and cmp.o with it) instead 
>>>>of rewriting it.  It has problems with keeping transmission going across 
>>>>bus-resets, and with the new raw1394 iso api, the whole thing would be 
>>>>better of as a userspace library (e.g. libiec61883).
>>>>
>>>>I dont think there ever was many users of this driver anyway :/
>>>
>>>Is userspace done and ready for use?
>>
>>Not that I know of... there was talk about a libiec61883 earlier, but 
>>nothing has happened there.  Do you want a userspace replacement before 
>>removing the driver?
> 
> Definitely.

OK, that's your call of course, but during the two year the driver has 
been in the kernel, I think there has been maybe a total of 5 mails with 
questions about it.  Also, there is hardly any IEEE1394 audio hardware 
available, unlike the market you have around DV-equipment.

Krisitian



