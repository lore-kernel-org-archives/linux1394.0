Subject: Re: [PATCH] firewire-sbp2: fix panic after rmmod with slow targets
Mime-Version: 1.0 (Apple Message framework v1244.3)
From: Chris Boot <bootc@bootc.net>
In-Reply-To: <1314045518-50629-1-git-send-email-bootc@bootc.net>
Date: Mon, 22 Aug 2011 23:38:25 +0100
Message-Id: <811318C8-1FD9-4E67-8346-13CFB69A0AF8@bootc.net>
References: <20110822163526.5b76d535@stein>
	<1314045518-50629-1-git-send-email-bootc@bootc.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On 22 Aug 2011, at 21:38, Chris Boot wrote:
> +	list_for_each_entry(lu, next, &tgt->lu_list, link) {

That'll teach me for assuming the define had the same number of arguments, =
and not compile-testing at least... :-(

I'll send rev 3 over shortly.

Chris


