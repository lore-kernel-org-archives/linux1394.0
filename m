Date: Thu, 15 Jan 2026 12:38:11 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_firewire=3A_ohci=3A_fix_index_of_pa?=
 =?US-ASCII?Q?ges_for_dma_address_to_1394_OHCI_IT_context?=
In-Reply-To: <20260115123523.GA179174@workstation.local>
References: <20260114131729.16133-1-o-takashi@sakamocchi.jp>
 <20260115123523.GA179174@workstation.local>
Message-ID: <A01763CF-665C-4215-9FD2-F6686AECC6F0@paranoici.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

So kernel tree 6.19 is already going to contain that fix soon?

Or for-next branch is some future release?

On 15 January 2026 12:35:23 UTC, Takashi Sakamoto <o-takashi@sakamocchi.jp> wr=
ote:
>On Wed, Jan 14, 2026 at 10:17:29PM +0900, Takashi Sakamoto wrote:
>> The index of pages for dma address was changed wrongly. This commit
>> corrents it.
>>=20
>> Fixes: ef6bdffbb88d ("firewire: core: stop using page private to store D=
MA mapping address")
>> Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
>> ---
>>  drivers/firewire/ohci.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>
>Applied to for-next branch.
>
>
>Regards
>
>Takashi Sakamoto
>
>
>_______________________________________________
>mailing list linux1394-devel@lists.sourceforge.net
>https://lists.sourceforge.net/lists/listinfo/linux1394-devel



