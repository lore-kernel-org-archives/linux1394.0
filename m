From: Olaf Hering <olh@suse.de>
Subject: Re: ????????????????????????????
Message-ID: <20030610184930.GA9188@suse.de>
References: <E19PXZN-0001G7-00@sc8-sf-list1.sourceforge.net> <20030610084651.GB2016@dynablaster.ivistar.de> <3EE5E2FA.2020100@cs.unc.edu> <20030610145915.GI2016@dynablaster.ivistar.de>
Mime-Version: 1.0
In-Reply-To: <20030610145915.GI2016@dynablaster.ivistar.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 11:51:07 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Micklei <andreas.micklei@ivistar.de>
Cc: linux1394-devel@lists.sourceforge.net

 On Tue, Jun 10, Andreas Micklei wrote:

> On Tue, Jun 10, 2003 at 09:54:02AM -0400, Justin Hensley wrote:
> > I'm getting them too, but I have mozilla's junk mail filtering turned 
> > on.  After you train it, it will automatically move those emails to your 
> > junk mail folder.
> 
> I have spamassassin, but linux1394 is on the whitelist. Well, I can
> use procmail, so this particular spam is no big deal for me.
> 
> However blocking this individual or perhaps letting only subscribed
> users post to the list might benefit all? Just a thought. I was just
> curious why nobody else complained before. Perhaps people have come to
> accept spam as normal.

just be more strict in what you accept:
:0 BHwf:
* ^Content-Type: *text/html
/dev/null

Gruss Olaf

-- 
USB is for mice, FireWire is for men!



