FROM httpd:2.4

RUN apt-get update && apt-get install -y --no-install-recommends \
    perl \
    cpanminus \
    libexpat1-dev \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

RUN cpanm CGI
RUN cpanm XML::Parser
RUN cpanm XML::XPath
RUN cpanm Date::Calc
RUN cpanm HTML::CalendarMonthSimple

RUN sed -i 's/#LoadModule cgid_module/LoadModule cgid_module/' /usr/local/apache2/conf/httpd.conf

# Clean up build-essential to keep the image slim
RUN apt-get purge -y --auto-remove build-essential

WORKDIR /usr/local/apache2/cgi-bin/
