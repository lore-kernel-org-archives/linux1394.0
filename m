Subject: Re: Receiving reads/writes with libraw1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040706214204.GH18792@conscoop.ottawa.on.ca>
References: <20040706214204.GH18792@conscoop.ottawa.on.ca>
Message-Id: <1089161424.9796.139.camel@arch.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  6 17:51:19 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <linux1394@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2004-07-06 at 17:42, Jody McIntyre wrote:
> I am using libraw1394 in an attempt to control an mLAN device from
> Linux.  Sending reads and writes to other devices is obvious, but 
> I can not figure out how to receive reads or writes from devices.  Can
> anyone point me to functions, documentation, or sample code that might
> help?  Sorry if this is an obvious question but I have looked around and
> can't find any code that does this.
> 
You are probably interested in address range mapping features in
libraw1394. You can register callbacks for operations on the address
ranges that you map. Also, you might be interested in our lbiec61883
with amdtp support, which is under development.





