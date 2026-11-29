FROM eclipse-temurin:17-jre
WORKDIR /app
COPY prebuilt/desktop_bridge.jar /app/desktop_bridge.jar
RUN mkdir -p /app/cs-extensions
COPY extensions/ /app/cs-extensions/
RUN mkdir -p /root/Documents/AnymeX/ExtensionSettings && \
    echo '{"movielinkbd_main_url":"https://h3k2ns.movielinkbd.li"}' > /root/Documents/AnymeX/ExtensionSettings/com.lagradost.cloudstream3.json
ENV CS_EXTENSIONS_DIR="/app/cs-extensions"
ENV CS_BRIDGE_TOKEN="67b6da27dd4970233f8afaec8ed5fcac489d19675af9f00ac993c3678fdad5d0"
ENV CS_ALLOWED_SOURCE_IDS="cs_debflixtest,cs_rtally,cs_movielinkbd,cs_cinetv,cs_castletvusevlc,cs_moviesmod,cs_topmovies,cs_kisskh,cs_doflix,cs_cinestream,cs_cinetmdb,cs_cinesimkl,debflix-skymovies,debflix-fibwatch,debflix-cinestream"
# CineStream and other multi-provider extensions benefit from adequate heap
ENV JAVA_TOOL_OPTIONS="-Xms128m -Xmx1024m -XX:MaxMetaspaceSize=256m -XX:+UseSerialGC -Djava.net.preferIPv4Stack=true -Djava.net.preferIPv4Addresses=true"
EXPOSE 8080
CMD ["java","-cp","/app/desktop_bridge.jar","com.anymex.desktop.RailwayHealthServerKt"]
