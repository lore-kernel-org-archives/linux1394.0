From: Olaf Hering <olh@suse.de>
Subject: Re: [PATCH] missing vmalloc in raw1394.c
Message-ID: <20030912083025.GA28762@suse.de>
References: <20030910075229.GA12225@suse.de> <3F60E89B.4020507@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3F60E89B.4020507@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Sep 12 02:29:39 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

 On Thu, Sep 11, Manfred Weihs wrote:

> What version of gcc are you using or do you have any idea, why your 
> compiler makes a problem, whereas I can compile it without any warning?

ppc64 has vmalloc() unresolved.

-- 
USB is for mice, FireWire is for men!

sUse lINUX ag, nÜRNBERG



