From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Did anybody ever test the benchmark of 1394 ?
Message-ID: <20030108164214.A21495@morpheus>
References: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk> <3E1C9011.3090008@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E1C9011.3090008@keyww.com>; from tgriggs@keyww.com on Wed, Jan 08, 2003 at 12:54:41PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 13:43:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: linux1394-devel@lists.sourceforge.net

* Travis Griggs (tgriggs@keyww.com) wrote:
> Personally, using satsend and satget, I have not been able to get
> above about 11MB/s before things just stop.

I can get 38 MBytes/sec with 

./satsend --speed 400 --channels 2 --packet 2500

(granted I haven't tried receiving that much data on the same machine
at the same time)

Are you having problems with dropped packets on slower hardware?

Regards,
Dan



