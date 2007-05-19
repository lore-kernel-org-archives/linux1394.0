From: Arnd Bergmann <arnd@arndb.de>
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
Date: Sun, 20 May 2007 01:55:25 +0200
References: <20070507021447.GA22197@vana.vc.cvut.cz>
In-Reply-To: <20070507021447.GA22197@vana.vc.cvut.cz>
MIME-Version: 1.0
Message-Id: <200705200155.26825.arnd@arndb.de>
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Petr Vandrovec <petr@vandrovec.name>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net, dan@dennedy.org, linux-kernel@vger.kernel.org

On Monday 07 May 2007, Petr Vandrovec wrote:
> +struct raw1394_cycle_timer32 {
> + =A0 =A0 =A0 =A0__u32 cycle_timer;
> + =A0 =A0 =A0 =A0__u64 local_time;
> +} __attribute__((packed));

Note that this data structure only needs conversion on x86_64 and ia64, but
not on powerpc and other 64 bit architectures that align __u64 also in
32 bit mode.

I would suggest you introduce a new __compat_u64 type as

typedef __u64 __compat_u64 __attribute__((aligned(4)));

in include/asm-{x86_64,ia64}/compat.h and as

typdef __u64 __compat_u64;

in the other architectures. Other people have hit the same problem
before and found varying workarounds, but I think we should just
do it correctly now.

	Arnd <><



