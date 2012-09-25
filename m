MIME-Version: 1.0
In-Reply-To: <20120925163118.4036b693@stein>
References: <1346699870-6477-1-git-send-email-stephan.gatzka@gmail.com>
	<20120925163118.4036b693@stein>
Date: Tue, 25 Sep 2012 19:51:44 +0200
Message-ID: <CAK6iBz-K5XkTJpe3abfaDZVrt6YWEcdZ2UkRhS7mw1xUtW2N4w@mail.gmail.com>
Subject: Re: [PATCH] firewire: ohci: get IR bit from TSB41BA3D phy
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net

> Is the initiated-reset bit set in the selfID packet which TSB41BA3D sends
> to remote nodes (when the TSB41BA3D based node initiated the reset)?

Yes. I've seen them using a FireSpy.

