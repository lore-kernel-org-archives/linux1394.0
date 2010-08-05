Message-ID: <4C5A8968.1090805@s5r6.in-berlin.de>
Date: Thu, 05 Aug 2010 11:50:32 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH libraw1394] Update struct fw_cdev_allocate usage for cdev
	ABI v4 kernel header
References: <tkrat.9a7c74143b0f179f@s5r6.in-berlin.de>	<tkrat.81f6b5b2d024dbfd@s5r6.in-berlin.de>	<tkrat.d9c49fb8070e4884@s5r6.in-berlin.de>	<AANLkTimUeToZ8-OgweXeizh_OGN5eofdyEofK+ckeKTU@mail.gmail.com>	<4C57CDD0.3000104@s5r6.in-berlin.de>
	<AANLkTi=R3=Q_MOckEgJMEOWesAqqgLWrtYjfZbztwaBp@mail.gmail.com>
In-Reply-To: <AANLkTi=R3=Q_MOckEgJMEOWesAqqgLWrtYjfZbztwaBp@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> On Tue, Aug 3, 2010 at 1:05 AM, Stefan Richter
> <stefanr@s5r6.in-berlin.de> wrote:
>> Should the rest of the patches (as far as they aren't as buggy as this
>> one) be rebased onto the parent of the bogus patch, or shall the history
>> remain as is and only a revert commit appended?
> 
> It depends on how you want to use the testing branch. If it is
> intended to be disposable, then I am willing to just cherrypick from
> it. If you want to keep it as an ongoing branch, then I am fine with a
> revert patch.

While a stable history has its upsides, I believe I cautioned in the
past that the testing branch is only there as a means to try out new
patches more conveniently than by applying them from a linux1394-devel mbox.

I prefer to discard the 100.00% buggy commit --- not because I am
terribly ashamed of it but so that readers of mainline libraw1394
history won't be irritated. :-)

Another aspect of the testing branch history that can be slightly
improved is that
      Update struct fw_cdev_allocate usage for cdev ABI v4 kernel header
should go before
      Fix FCP and ARM source node ID on new firewire backend.
or, perhaps better, they should be merged into a single commit.  Else
there is a window of 2 commits with a runtime regression in
raw1394_arm_register and raw1394_start_fcp_listen.  That's a small
window, but a secondary role of libraw1394 is to serve as a code example
for correct <linux/firewire-cdev.h> programming.  (An fw-cdev client
which announces itself as ABI v4 compliant always needs to fill
fw_cdev_allocate.region_end.)

And one more thing:  The two munmap related hunks of
      Fix raw1394_iso_stop on the new firewire backend.
are unnecessary.

I will bother you with a new branch later.
-- 
Stefan Richter
-=====-==-=- =--- --=-=
http://arcgraph.de/sr/



