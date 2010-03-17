MIME-Version: 1.0
In-Reply-To: <tkrat.be9aaf962b6d63b3@s5r6.in-berlin.de>
References: <55a4f86e1003171546m11f7a502u648622d1d61793d6@mail.gmail.com>
	<tkrat.be9aaf962b6d63b3@s5r6.in-berlin.de>
Date: Wed, 17 Mar 2010 16:31:56 -0700
Message-ID: <55a4f86e1003171631i323fe5f8w55206efe7d9a5ed6@mail.gmail.com>
Subject: Re: Are we failing to put the model number in the modalias string?
From: =?UTF-8?Q?Maciej_=C5=BBenczykowski?= <zenczykowski@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

I think you should first pull everything (ie. all 4 values) from the
root directory, and then overwrite it with values from the unit
directory.



