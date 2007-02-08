Message-ID: <45CB92CF.80604@s5r6.in-berlin.de>
Date: Thu, 08 Feb 2007 22:14:55 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: New juju patch series
References: <59ad55d30702061201j4f31b1fdq512775c39d26af26@mail.gmail.com>
In-Reply-To: <59ad55d30702061201j4f31b1fdq512775c39d26af26@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, zaitcev@redhat.com

Worked for me in a brief runtime test on a VIA card. BTW, the 1394a
async bandwidth improvement from your previous submission deserves a
special mention here.

I committed the series to linux1394-2.6.git with two small changes:
  - use atomic_inc_return in patch 9/11
  - trailing whitespace stripped off patch 1/11 and 3/11
Hope it's OK.
-- 
Stefan Richter
-=====-=-=== --=- -=---
http://arcgraph.de/sr/



