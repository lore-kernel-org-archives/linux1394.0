From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: updated versions of satsend/satget
Message-ID: <20030114211843.A14884@morpheus>
References: <3E2338ED.4070603@keyww.com> <m3n0m42qk1.fsf@lugabout.jhcloos.org> <3E23B1AD.3010906@keyww.com> <m33cnv318n.fsf@lugabout.jhcloos.org> <3E247C00.1040607@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E247C00.1040607@keyww.com>; from tgriggs@keyww.com on Tue, Jan 14, 2003 at 01:07:12PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 14 18:19:03 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: "James H. Cloos Jr." <cloos@jhcloos.com>, linux1394-devel@lists.sourceforge.net

* Travis Griggs (tgriggs@keyww.com) wrote:
> This is something that I think could be clearer in the libraw 
> installation documentation. Debian distros (don't know about others) 
> stick the libraw1394 stuff in /usr, not /usr/local as the autogen.sh 
> defaults to. I know that I've heard a number of different tunes about 
> where its _supposed_ to be, but the lay guy probably doesn't care. Using 
> autogen.sh --prefix=/usr avoids this, but I've wondered a many a time, 
> if that shouldn't be the default, instead of /usr/local.

This is really an issue for distributors, not us...

It is conventional for user-compiled software to be installed in
/usr/local. Most Linux distributions allow headers and libraries in
/usr/local to override system-installed ones. (In James' case, I would
have expected that the new libraw.so and header would have taken
precedence over the vendor-supplied ones in /usr, not sure why that
didn't happen).

Regards,
Dan



