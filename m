From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: delurking with questions
Message-ID: <20021021205016.B6748@morpheus>
References: <3DB476D8.7080509@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3DB476D8.7080509@keyww.com>; from tgriggs@keyww.com on Mon, Oct 21, 2002 at 02:51:20PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 17:51:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> * Where can I go to get a short list of the iso api and how to use it?
> 
> * Formerly, I had written my little send/recieve programs based on one 
> of the test-libraw boilerplate programs? Are there newer/better examples 
> of just iso setup, send, recieve.

The existing raw1394 ISO api does not work very well. I recommend you
test the new/improved rawiso branch I am working on. You'll need to
install an SVN client to get the code from SVN (see
linux1394.org). The rawiso branch includes a patch to libraw1394 that
adds the new ISO api to raw1394.h. (if you are interested in testing
this, let me know - I will promise to write more thorough
documentation and provide example code).

Regards,
Dan



