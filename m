From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: problems with rawiso api
Message-ID: <20021024235932.A13312@morpheus>
References: <20021022014317.GH536@phunnypharm.org> <3DB58741.7040809@keyww.com> <20021022143023.A8080@morpheus> <3DB5AB07.2000309@keyww.com> <20021022173438.B8418@morpheus> <3DB5D259.2000008@keyww.com> <20021022192527.A8632@morpheus> <3DB6D62E.6010903@keyww.com> <20021023155206.C10268@morpheus> <3DB897F4.6030801@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DB897F4.6030801@keyww.com>; from tgriggs@keyww.com on Thu, Oct 24, 2002 at 06:01:40PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 24 21:00:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> raw1394_iso_recv_start: Innapropriate ioctl for device
> (or ..._xmit_start for the other one, but some error)

Did you compile and load the ieee1394 modules from the rawiso branch?
Looks like the running kernel doesn't know about rawiso...

Hate to drop this on you, but I'm just about to commit an API change
to libraw1394-rawiso =)... The new API is much simpler and hides a lot
of the complexity of managing the ringbuffer. This should be the last
change for a while however, I'm trying to get rawiso merged into the
trunk ASAP.

I will provide revised example code and documentation for the new API
ASAP...

Regards,
Dan



