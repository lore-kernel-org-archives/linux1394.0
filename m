From: Jody McIntyre <linux1394@modernduck.com>
Subject: Re: Receiving reads/writes with libraw1394
Message-ID: <20040707011704.GI18792@conscoop.ottawa.on.ca>
References: <20040706214204.GH18792@conscoop.ottawa.on.ca> <1089161424.9796.139.camel@arch.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1089161424.9796.139.camel@arch.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  6 18:18:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Jul 06, 2004 at 08:50:24PM -0400, Dan Dennedy wrote:

> You are probably interested in address range mapping features in
> libraw1394. You can register callbacks for operations on the address
> ranges that you map. Also, you might be interested in our lbiec61883
> with amdtp support, which is under development.

Thanks for the pointer.  Yes, I am interested in libiec61883's amdtp
support and have been following your posts here.  What would be even
nicer would be a way to have an amdtp device show up as an ALSA sound
device, but I haven't looked into how hard that would be.  I'm still on
the first step of getting the mLan device to send amdtp data :)

Jody



