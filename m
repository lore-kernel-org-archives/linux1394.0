Subject: Re: making sure I understand loop_iterate()
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3E14A590.2090402@keyww.com>
References: <3E14A590.2090402@keyww.com>
Message-Id: <1041544779.790.50.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 14:17:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-01-02 at 15:48, Travis Griggs wrote:
> a) When one calls loop_iterate(), one or more (or is it always just one) 
> handler call backs may be executed as a result
more

> b) the handlers are executed before code execution continues after the 
> loop_iterate() call
correct

> c) if there is no data to receive, loop_iterate() will block until there is
correct

> d) to avoid blocking as in above (c), use a poll() construct to check if 
> there is data, conditionally executing the loop_iterate() based on the 
> result
> 
correct, this is what I am doing in all my apps now





