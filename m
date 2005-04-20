Subject: Re: question about 1394 webcam
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20050420131854.16839.qmail@web17109.mail.tpe.yahoo.com>
References: <20050420131854.16839.qmail@web17109.mail.tpe.yahoo.com>
Message-Id: <1114014055.5781.26.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 20 09:23:32 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: alexjoyee <alexjoyee@yahoo.com.tw>
Cc: linux1394-devel@lists.sourceforge.net

This belongs on the user list, not devel.

On Wed, 2005-04-20 at 21:18 +0800, alexjoyee wrote:
> Hi all, 
>    I would like to use my iBot 1394 webcam on linux. I
> use dvgrab and libdc to show image, but some error

You can not use dvgrab with an iBot. See the FAQ on linux1394.org.

> ----------------------------------
> [root@localhost examples]# ./dc1394_multiview
> Unable to aquire a raw1394 handle
> : No such file or directory
> did you load the drivers?

Well, did you? Do you understand how to determine if the driver is
loaded and the proper /dev/... files are setup?

> Could you tell how to do and let me be able to use my
> 1394webcam on linux??

I will address this at a high, user-level since it appears that you are
a beginner. Apparantly, you are using a 2.6 kernel that has broken
support for IEEE 1394 hotplug and related things (/dev/...) that would
take care of most things for you automatically. Currently, that includes
all released 2.6 kernels. Only the next major kernel release (2.6.12)
fixes these things. Unfortunately, popular distros are providing the 2.6
kernel without addressing many applications that are impacted by all of
its changes. Also, unfortunately, our project slacked and failed to
address this during the 2.5 development time period. (Yes, I am part of
the problem too.)

Consequently, you get to experience yet again what makes Linux suck for
general purpose usage--poor management. Since I am a developer and power
user, I do not have enough exposure to distros from the user perspective
to recommend one that mostly JustWorks especially with respect to
desktop and multimedia usage and which uses kernel 2.4 by default or
uses kernel 2.6 but addresses the details especially for IEEE 1394. 

Do you want the details on how to make this work without having to
switch to a better-managed distro? There is plenty of information on our
website and in the mailing list archives if you would please take the
time to research it.

Quick tip: load the raw1394 and video1394 drivers and make sure
the /dev/... files are setup according to the respective pages on
linux1394.org. If you do that and still get an error with
dc1394_multiview, then send a message to linux1394-user@lists.sf.net
with the error message and in your message, demonstrate that the drivers
are loaded and /dev is setup correctly.





