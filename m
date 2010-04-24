Message-ID: <4BD24127.7010106@s5r6.in-berlin.de>
Date: Sat, 24 Apr 2010 02:53:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] Fixed tlabel exhaustion problem
References: <1272065245-10192-1-git-send-email-phurley@charter.net>
In-Reply-To: <1272065245-10192-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <phurley@charter.net>
Cc: linux1394-devel@lists.sourceforge.net

Peter Hurley wrote:
> fw_core_handle_response() was not properly clearing tlabel_mask. This
> was resulting in premature tlabel exhaustion.

When I commit this, may I add "Signed-off-by: Peter Hurley
<phurley@charter.net>" in line with
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=Documentation/SubmittingPatches;h=72651f788f4e3536149ef5e7ddfbed96a8f14d2f#l286
?

...
> @@ -828,7 +828,7 @@ void fw_core_handle_response(struct fw_card *card, struct fw_packet *p)
>  	list_for_each_entry(t, &card->transaction_list, link) {
>  		if (t->node_id == source && t->tlabel == tlabel) {
>  			list_del(&t->link);
> -			card->tlabel_mask &= ~(1 << t->tlabel);
> +			card->tlabel_mask &= ~(1ULL << t->tlabel);
>  			break;
>  		}
>  	}

Good find.  I missed that when I changed struct fw_card.tlabel_mask from
int to u64 in 2.6.31.  When I wrote this, I saw tlabels cycling through
00..3f as intended due to transactions of the types that are finished by
transmit_complete_callback() instead of fw_core_handle_response(), so I
thought that my work was done and missed that fw_core_handle_response()
was still on 32 bits...

AFAIU, we still need to fix the fw_send_request() mod_timer() induced
DoS bug though.
-- 
Stefan Richter
-=====-==-=- -=-- ==---
http://arcgraph.de/sr/



