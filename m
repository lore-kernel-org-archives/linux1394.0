Message-ID: <47F299D0.3010604@s5r6.in-berlin.de>
Date: Tue, 01 Apr 2008 22:23:44 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] IEEE1394: Remove superfluous calls to kobject_set_name().
References: <alpine.LFD.1.00.0803271046150.7884@localhost.localdomain>
In-Reply-To: <alpine.LFD.1.00.0803271046150.7884@localhost.localdomain>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Robert P. J. Day" <rpjday@crashcourse.ca>
Cc: Greg KH <greg@kroah.com>, linux1394-devel@lists.sourceforge.net

Robert P. J. Day wrote:
> Unless you're adding a kobject to the sysfs hierarchy, there is no
> point setting its kobject name.

Committed to linux1394-2.6.git.  Thanks,
-- 
Stefan Richter
-=====-==--- -=-- ----=
http://arcgraph.de/sr/



