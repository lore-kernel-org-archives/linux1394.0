From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: problems with rawiso api
Message-ID: <20021025125628.B14275@morpheus>
References: <20021022143023.A8080@morpheus> <3DB5AB07.2000309@keyww.com> <20021022173438.B8418@morpheus> <3DB5D259.2000008@keyww.com> <20021022192527.A8632@morpheus> <3DB6D62E.6010903@keyww.com> <20021023155206.C10268@morpheus> <3DB897F4.6030801@keyww.com> <20021024235932.A13312@morpheus> <3DB96D1C.6070203@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DB96D1C.6070203@keyww.com>; from tgriggs@keyww.com on Fri, Oct 25, 2002 at 09:11:08AM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 09:57:16 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> I'm pretty sure that I did, given that I had to go through the
> experience of getting the version mangling stuff to match my current
> kernel. But who really knows I guess. :( Is there a way to query a
> module version... to see if you've really got the one you think you
> do in there?

I don't know... This would be a good feature to add to raw1394 if it
isn't already =).

Try 'grep hpsb_iso /proc/ksyms', that should tell you if rawiso is
available.

> That's fine. That would be nice to have it on the trunk. When you say 
> "about", do you mean later today or, in a couple of days, or...?

The API changes are already committed (last night). I am now writing
thorough documentation and sample code, which I will send to the
linux1394-devel list as soon as it's finished. At that point I'll ask
for permission to merge rawiso. Then you won't have to do the SVN
branch dance anymore =).

Regards,
Dan



