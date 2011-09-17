Date: Sat, 17 Sep 2011 15:34:22 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Add support for TSB41BA3D phy
Message-ID: <20110917153422.6b7cf445@stein>
In-Reply-To: <1315859033-9440-1-git-send-email-stephan@gatzka.org>
References: <1315859033-9440-1-git-send-email-stephan@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stephan Gatzka <stephan@gatzka.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sep 12 Stephan Gatzka wrote:
> This patch adds implements a work around for the Texas Instruments PHY
> TSB41BA3D. This phy has a bug at least in combination with the TI LLCs
> TSB82AA2B and TSB12LV26. The selfid coming from the locally connected
> phy is not propagated into the selfid buffer of the OHCI (see
> http://www.ti.com/litv/pdf/sllz059 for details). The main idea is to
> construct the selfid ourselves.

Thank you very much for this hardware enablement, and for your patience
with my change requests.

I committed this and its prerequisite patch "Move code from the bus reset
tasklet into a workqueue" in my local git repository.  I hope to publish a
repo soon which Stephen Rothwell can pull into linux-next, as long as
kernel.org is not operational.

I will probably post a follow-on patch RSN which tweaks some minor things
like whitespace or the log message of your changes (log when a TSB41BA3D
was found, keep silent when a different phy was found --- by far most
TSB82AA2s have a TSB81BA3 attached).
-- 
Stefan Richter
-=====-==-== =--= =---=
http://arcgraph.de/sr/



